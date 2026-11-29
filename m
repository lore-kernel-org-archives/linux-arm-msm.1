Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911225;
	b=K2d7z5mEAnIyiTO4j75ZhjG1IdDkL25iP5OyFpIeAG03G3qKrrT1iT1RNUM4oWmLrkEd
	 k3Mk1eRh2fjufBldyoRDQYTAGPQ4Q5804T/rpAMcGo8M8MfcFWKZU6OUQaDbwP4UFmZHd
	 Gdu8XzEm5qY3tRWjLCTiM8UxutzazsuDWf9pTlZUmjwTnpNnA1rSSvMBxHzBtF/bGimTH
	 OG9MazDCMLZ3o+5a3Zt+J8fNf4+nsA11xDX0yBhToytIrofQB8MhqRhV41HqecdZpz8yu
	 dauWYO3wnelcR04v5IJWvy5Jqf1OExIYf71oOi1b3PWEY2HhX5aY2UvhrInrO+lFh4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
	b=nQ+xQyfkObetWCfUXtjuk7fr2yxhEFtbSrY9wZPiloOON1iFN3LEEo9godmRctu+wyWw
	 qRPHB8Fnszq0By73pUczywBuk/hrqY0mM37ZibhGA6jEyCd3EePtEIIVnZMwfXsvZn7MP
	 sbBhGWXmP7+qrs3tMFNvtc539MRbZ4x9c6Md25njI2j+qx5csy6K9oqPy20dAOQTElDtk
	 nqancVQ0akGqrlJPnizFgcwhgM+SwjuPhBEpgCqo8ya15Pguka4azxJ1rDQ+iuxATJB9d
	 S7mW2gzeT4Dp0SgMJgZqh2mvMUJCjH3vhbu3afDDuV4d3vJd1Iq1sU9wRCMlu5FewSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHJd2ls;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C46606A683
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C46606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqHJd2ls
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso7126299f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911223; x=1796516023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
        b=bqHJd2lscouVG1rB7tza696WqyNF/IgQJfYELbfmZh10FuecxW5yPO0kZ80QWpyfAs
         OxzO7AKTySumCKdyWenvdNZeuZv5hwqYi4NnhDIX0GrxTGYm8ekm18W95PyB23RJ1gjx
         uF1oLOEK4tsHW2W4BCM3V/jUDxwwJjYEip7AWqBRnvvq698CsPjACPtzpIX5bkRGeSIb
         zjoSdQ/2tmqYhiMxrfbcKFBKFHobNbYU/6uj5G3tJO823Tt+eA/Juq7PskUYfSctC07i
         0/bIL1k5nYUpoj5u9HaySKHp0nR748gk0gVtZQox6oN7bu+jApRbEfkmgE1pmbehORUG
         NIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911223; x=1796516023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzARBBGT7qu02SqrrS73WJA0zKgHi6WmWmKRlVd6YOo=;
        b=NTmAZls9DdrT9jy32Z8rp+Lu34qe14XF77ciS+wHokgjwYkIs+0weq/rVwO0KC3/cb
         2jQpy6dB20/BWdLy3yT9yi3zBhrsvhTbdS1Z2CWJDFAkkutf0XndQEtVI2L7zEaL4Zg/
         B9Vpx7Y80pqmKbhFFQcZ6a/lH3Wo2JO+EHCvL5SPKnmdmiR9btaVrbuByvxMrpnNOYdO
         6buEz94JKz5NHUWKVMb0yuR6s3TzwvsE+DGkYTDZeOM+XH0xPzhxBR42y25CsqciBiby
         HKNFKmwSWgP9TFpNpjHbHZcq6FPYFAhrnAQB2Pk1VywMmdEpEUfT9RZRNSJs1Kjkru3K
         xg2w==
X-Forwarded-Encrypted: i=1; AL+hErHwTa6R3+2/H/QOF4E5ku8jYCgCRWSsI8nIBuKhYdG1t7pWAl6OhiKg25V08AvAhr6Nq6rWPEngp9JNVRxr@vger.kernel.org
X-Gm-Message-State: APuU4Z8eIcOgIvoVWIV2ZRDUJB3XFxO2JQwOr4DuhPnsY6eYcNBksKM+
	vFG6u54Kv5eZjbr83DLjAGXDMqPEYmLxfW5nn977eCReSSgkMu07p8Mj
X-Gm-Gg: AZFdTZdaCA+BYHseoBpdaZRVWND030a6xcT8zShsA0chblYm/OXUSa8ntgMl2/Lrc4M
	LC0ryiq1sDJPalMaHwILXXeX9cK1IaycMOwqFZ9mv9Q6JqwmQRUlmePV54w9kxLAt9dS0p5mW7N
	T1Y5DD0B7Niej5pdGTpyj++wkQSeyvMerQ1R2ed/olSQdSvjmhxs2r7CaE7L1GYEVhR52hB09fh
	GBHmTxMhg51vs210uSEtXQ3g0TxMIgTVbD8C0vXoMErZ8LSqTnOSIjWZk6xOY/L1vEDTIGkMyNp
	ueF4P6AQkSuVWiIfMoPHFC6vcunBs8Hc47wsizz6ZFi36gMJ2CeYmC4KpKf+tV7/GZ7oiNTgqwQ
	tCVoN+USDa4/MwfjJxR0kXHDCzFqxB9o7VsQBbWW57DjJgKBb7ScpHAcJlVXPgJMGnDWh6pg+Fx
	8ymQLogaWp64ztbvr6JXuftUTn5EjMHT4RWct+ir9amCpWQtRBO3gHIHnzfMXAoude3YzRbBm2f
	e0C1dgXAE5YX01iYhu8sUScRyVMp33Ms/NvyC5oiG9wiDBADxno4PEc+VQWpmtl45GwFSHpmHHp
	zTHh09mQxZzkHI8OObtHWGv4AgT0Ko0Ns2+sFNkJvjwg5MS+2fbgfF42uMaZnL8/0X7zl3Y/gVk
	=
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr724753775e9.11.1795911223404;
        Sat, 28 Nov 2026 16:13:43 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:42 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 2/3] dt-bindings: arm: qcom: Document Samsung Galaxy A3 (SM-A300F)
Date: Sun, 29 Nov 2026 03:13:33 +0300
Message-ID: <20261129001334.988276-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

Document the compatible for Samsung Galaxy A3 (2015) LTE variant
(SM-A300F, codename a3lte), which shares its hardware design with
Samsung Galaxy A3U (SM-A300FU, samsung,a3u-eur) except for the modem
firmware memory reservation size.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a71577958..025f5651e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -310,6 +310,11 @@ properties:
               - yiming,uz801-v3
           - const: qcom,msm8916
 
+      - items:
+          - const: samsung,a3lte
+          - const: samsung,a3u-eur
+          - const: qcom,msm8916
+
       - items:
           - enum:
               - xiaomi,riva
-- 
2.43.0

