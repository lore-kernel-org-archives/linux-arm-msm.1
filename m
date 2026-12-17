Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466373;
	b=Xm//a1RnEs0hkne5Wi4l7Qc5i0CezfY0ozd4T+TvdeC1uc8XFRD8v0dIQ8hvHk+fdacW
	 PIQQmixhk/osNUeN646k2zCfW6ebhXh1EoG0GrrMlL7pfufn+rSOwCAQi7ZcQOCTY6qJ0
	 /hGzkdHeiQSrWE60+sEXESM+iS9VwWb+uKlhkYkkNgCdjjON0JSBLl4f1ugq7LHyVvuoj
	 8VJ8HX/Ef+TYyfRU2BAW6TNlGRWKgY2NzzGZHHZxZoHdWQKH6ys9z0ZrHVmO33gMiUgB9
	 p3Lp5Ra8CG9OXZOTBbxFxt9UgB9wZX9gYW7CwetnLSjXl46GmsXZ8PK0Gpw/ypxd/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
	b=mCdwax6rrF+noh/F9vdWIWFgsw4q+XVZc8tgVPL+b8RRGNhD05JjsNHnaPtvZvx+ZYpl
	 /2XYCC9fewvZ200qDfrVvU66lKc8mkJRmoJ+J+h0p9OklMxzbprW9EXFovOVNkF4BZ5zR
	 b0kD4+g3d8CcUR9a+noeg1PMaV5aVMecOuJrU+CbN/PspQr86/W7qmZm+UVfkPnJoKOoo
	 7uONdnKbXrEFNeQIcFsYn+Rvl0jHWkra9Bp5UUM5ei4Q2H6bw7I/9O5k3OtY1IbGsR/gL
	 Vp5D5Oeq3ZI2OPT4zy4xgZ4DGVea9JYn3931bvJVPaDE8FqRON8LGgdH7f+RhO6v4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC88606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 00:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC88606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lQzE9iyT
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4adf4431ca0so42336fac.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466371; x=1798071171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=lQzE9iyTLtBG22UK7ztjzwxEO6nWfm38lCbIFAkbfib1+0NR++r6qCGD3FfFijg5hW
         ta1plVo8Gymh0rBmbktSRo9OM5KN9q21NWEnedQFXYXeL/ist3NI39gpc/N0vGXNPYep
         IP8t9+ri0WdrjTwsRnD2mULzCefT1AcdNDjCQUobNjO7BFkD8mvy2FoearaodhYDzk3t
         uioDmxTHCaYXY+gKsg0APnVwyZ0eypExDkMMiHSxYmfaKvdAk74N36aqn6ID18cswhM/
         L4igQ09bysB42efvEBXTyAGvO2y5ork00RT6HUwlUPWEwopA1k/eyH1dIjGnHLyxCr42
         Wy9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466371; x=1798071171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncTq2MK0nqsWCny8VQSQ9X9VceMxJked5XlJj9FBONc=;
        b=n1p3terrB42R93Xo+6n8xmZ1fS6qTx19huIg2z2LofnhCCaUxQVvIwPnPCNkr2fak/
         EtpaW0EdbENnGKXSCE9wV8GThKmchJjgbpvNg2QZUIj28Q53pxxBJkadHKbNxu7oBNvO
         UQxt/TffhJ3farW7WNBeEM5DbBFYIe7yh31R8xvH/ijjCBiQBAuWsKjYVucgID9ObYWq
         4gBR2N9FEjSt6HhTDEpURLtp4CGBkNkWRbb3jxKMST9n9OWhkee+1WwJR3cuSSLas/WV
         xW5fpc0tuv5dD9r7Xzmw+jXCeW4Rbk7URKLdcOnRUY740LYgcC0KxohgP1NkvAgU085x
         zW7A==
X-Forwarded-Encrypted: i=1; AL+hErF8IkqY6bSkFlpDuKcbFjb/w2ztcnkfwyBhIR0S5Hhoqb13FtGMDDMslYF/v5KbSFFkc9wyHbmEzN7OLHHb@vger.kernel.org
X-Gm-Message-State: AB4q+uGPTWrjPBDhn5FvUQ3ajiGRQrm2BEAlKpY1Oimfzewbyyzkv72d
	k+M5u/vWi4JqFSm6XwEge6uFWTz6WUaQubkATUMhdiygTpVBOV2pNJKSAcfYV3U99cw=
X-Gm-Gg: AZFdTZcNWvWYLSR3phm81TjIZceJvrPPsQtQcssPOZCrlXUCtqz7sojN3su2/2pjtqS
	NXECUME6Gu5mbtOLaImwXxDtnvQR7DKIUXVg0zVkXDTO3FC8FNwp2Q07stKB73ra1xK6WX4kJ8d
	nE4tOfJ8q1phoP0WvvJufTPRiz1wwqdcuUPUMgaCPHYTlEERUWXl0cy9oNDwhDBewamsrS3nX0X
	wzWDGiIoa45VAj4a2HPYshRix577evv4WqVyEKBk1ogYGO5cAS201H1nOdoLqhKqLqGCufI9F1M
	sK2QU3kp6zUpl0rCHH0Z7adeXitTXbOFecE6C+cDK2uxKWjA9iFfY1qolfpJ2832XlppqM6w3XB
	jxAIijUQ7+lMqIurZofizSgzlTDhQn0Y7vbuPBGWjzUaqWZDs5h/GC45FYi43OXblVKO2gwAyBQ
	vYEjxmJsykYpVY2lK/Yetn1T5mGS0k11HvZARygRpqwjlyQ5cFhEiuqu9Y7rQiDTEFU5cZw8KzM
	YdSw0vjaVWE8dPFXwzw1crBR7pL+uxoIh2BG00Z3n4NWgpi7Uxq6C2kboYRr2DDbZbRPP9hjFnF
	M+hhRXUvC+DmLnNCfLyiQ7U88jv4+VtPwNucDNv4NrilQA5j4jsO1Uo1Kjr+PPRsvvWShLo3Cpq
	NWM4=
X-Received: by 2002:a05:6870:e249:b0:50b:3765:cf5 with SMTP id 586e51a60fabf-50c8bcb71d5mr45545fac.26.1797466371672;
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:51 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	daniel@riscstar.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: phy: qcom: add qca808x support
Date: Wed, 16 Dec 2026 18:12:45 -0600
Message-ID: <20261217001248.2558159-1-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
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

The Qualcomm QCA8081 PHY (and compatible devices) has four power inputs
available.  Not all designs need to control them, and some might connect
multiple power inputs to the same rail.  This series makes it possible
to optionally specify these regulators.

The four optional regulators are looked up by name, and each one
that is defined is enabled.  When this process completes, if any
regulators were successfully enabled, a delay is imposed.  The
delay period is defined by the PHY's "reset-assert-delay" property.

The datasheet indicates that 23 msec exceeds the worst case power-up
time, so that is what will be used for the TC9564 board we have that
uses this PHY.

					-Alex

Between version 2 and version 3:
- Added Krzysztof's Acked-by tag to patch 1
- Added Maxime's Reviewed-by tag to patch 2

Version 2 is available here:
  https://lore.kernel.org/lkml/20261015143849.483339-1-elder@riscstar.com/

Between version 1 and version 2:
- Add a devicetree binding update that was not provided in v1
- Remove #ifdef CONFIG_OF from the body of qca808x_power_on()

Version 1 is available here:
  https://lore.kernel.org/lkml/20261014172300.292324-1-elder@riscstar.com/

					-Alex

Daniel Thompson (2):
  dt-bindings: net: qca,qca808x: Add regulator properties
  net: phy: qcom: qca808x: Add regulator management

 .../devicetree/bindings/net/qca,qca808x.yaml  | 16 ++++++++++
 drivers/net/phy/qcom/qca808x.c                | 29 +++++++++++++++++++
 2 files changed, 45 insertions(+)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.53.0

