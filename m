Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823624;
	b=okFNNYlBN4/qssraR30Vm1zW/m0NeLw7IVXO1gSXn/MXHlm21qclwg5yyRFtPfR2dV2C
	 UDIdHoX/mgepCBLDhX/3gqLjHflE7uUf2++21kTDrP5VTDqjSmaLjognNTio/M1wl/rOa
	 6n5SHL/g5HzGTj+AmV/flhYPpKXSotMiOfYDQSpiWnNDF3CJzm/d7DwK4P7VJe1UogfPR
	 DqATqpfG0eEXftT9ex8Vvt1scRvxhAsY+qRAkFUXrdiZTZMZLGxuF11fw+LfOYBtZb1pT
	 WlmFLPwCUQEFPg+By2X9Fgit5/3f+5WTnvn7NgX2kF+B92NqvkrNBnfncyrb5Mirn8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
	b=0aPE0dmENR8pmq+ldUcTCXr8iX5yXMm9UizA7umRJTjlxSvmvpUpW6M2s0vnC61HuEjw
	 ueFaCeCS+5rjOx32nJs77xghrTEm0jyayPROu8I7uJPIybbq8OceaLMe3Ep3SPA+k9oCP
	 /0U/OYtREvoSWODVQcCboDAcTIIEapvZNfN+83CMD8Zf462ZJ8SMAdCGxKrjA/tHtPTbN
	 mcHXrZSt1CQDL+pP+eIONZWzxdp5Ph9BF6uevY9p94aIjEmM1vYXurxDOPmH2I/uAx8UP
	 JEKzdgsIg+5ZBD+ZaUb6B5UTcleSrdCKKPGb2GdG9ncx8ONnEAfs9qTBxV3sCAATFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3BA606A686
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 17:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3BA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9528b562a48so1052137485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 09:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823623; x=1799428423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=kCFdn39JqZA5HDTjf9Q2CM0pek6dbCaxxtoQv0Lb6ZZcsAi3s7iCYhwRbyQF2TaE6G
         iB6ZQL8Yd3KOxS0xlX6c6WJSNr3kCFl8Ip4gJwDT9iG8ef8igoPXMj8UWO6Dek2zqmFs
         9JPXZAapzeMU/YdWpGotIDzkH7/jt8QE3K4HTl7SZ4DPMyfD5fGM1hHSXSxOa3MGyW8T
         RURy58ut0A+WvRqdoADV5/E49F8C+d2B2rcXQP7ef9staUwCHnefTG4TbrbkSZ9WLz4+
         i4WApwS69qwovwuLFmriXyomS9ou4yJIPWRZp0u6XqxaQIs45j/zEH9bjAJuutupvjbS
         jd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823623; x=1799428423;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=luFfAeoZGYJ4f9YsFFap26w6Kj4ifLiRmoKGHoF7l6XM1+OnNv12s7TH6L1yRMysJl
         x9knrjrAgmBrwPQLV3sP4pDSC4M1BmxuQ6i2TJzlZbygXCHtMvEr8vw7UvfmdRsH2cwS
         M5AbfAQX+tCRPEwDQeChFcE6eldXiII+vVt64tJAmrFmTAfW2pOJDeEEVNGd78QeTAMC
         TxYI9Y84hMa+CRD9maTHe6ttUUHRyLzI2X9qBoNujmO99HD8xX/qS5p8Tnxn4T+3if3u
         co0CcwLKKLyFinJcfIAJ8NxO9F+j3kmRbr5rxeBAaHqCoiCLSGc9qoZs22Xcvm0LFYSc
         DjqA==
X-Forwarded-Encrypted: i=1; AL+hErFgFAbe763JCHgxy6N7i5SRsuLMQDYiLtf9mOw8+b81h5WCkYtKVlvp5qden9vVZcviPaRib5r5wRyStY5U@vger.kernel.org
X-Gm-Message-State: AB4q+uHUCoqJ5J+9qykhF9RMvTlBH9GN1X+lnNXvvtWoxKD9kYCV+85Y
	ok9FoDVsTYu9xVwfGRddx59kndAtX5qt5vMohGrJy6zrz9iDe8Ls519A
X-Gm-Gg: AZFdTZcym6WedpQpaL1ASnB9DV/nKH4hMUqptERKB56TpDSb5Ar9C6D1RLpgS2EYFrw
	DFNDhtprvt2HGkAQJLIM1xUmrdJCjeh0y73YwpNODl/U6XjKNELkB2BQr8ffB91ycFDzzPgL2dv
	esh6fP4FBSOMgjI4mVFWmI2xy1k8fDwiCnevvAM4iaIrfHoEHrZct6AV+GepLhp7GNg2T0Xi+KO
	YODXxyDZ62mmu7YBN8Ffp+hsJ8y5CA20k1hZqPS9eYj2GLQzADOr+JFzxHChxgMLHPQiEEkVgVd
	dTgfNa4I+VMsd1baIKNub4injCu/HrgWast6G9V42Ki9C3vGeNJb54t7IpIO4QSKJ+KQhFlZeha
	rUc6z3O7fNf4lRZYifRz+x90JHCMEaTBMVUmZkruFuZR29K8Az8mSMVnZd1HyJV3pdq0+kiL7u/
	0DtxO/KWxSQva7UKlfircZ3qjEwgvQtVizhC3Gy2OrAXvf5x4TBTVaSbKQ+VfaiT4XxxjrEYrqh
	CTR9UBp/wRe22TRq2C4Kbpr4xRnBtTu7dVXTtef0+F8mqowvO6Nod9rLTUT1LKBRprs8LZ99Vj2
	mhrVeox5O6lQNIkBZXxBh60QV224H64rZ1/Yb8BWCfdUvLeJfFITSkY=
X-Received: by 2002:a05:620a:a7dc:10b0:95b:d226:2acc with SMTP id af79cd13be357-95bd2262b99mr2899110585a.13.1798823622622;
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm3015286385a.3.2027.01.01.09.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Message-ID: <78e28421f5739e623438884bf1df8311.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:22 +0000
Subject: [PATCH v2 1/2] dt-bindings: backlight: qcom-wled: add PM7325B compatible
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
Content-Transfer-Encoding: 8bit

The PM7325B/PM8350B PMIC integrates a WLED backlight controller that
shares the WLED5 programming interface of the PM8150L (same register
layout, 15-bit brightness). Document the new qcom,pm7325b-wled
compatible and group it with qcom,pm8150l-wled in the WLED5 brightness
constraint block so dtbs_check applies the 0..32767 limits.

The compatible is intentionally not made a fallback of qcom,pm8150l-wled
even though the programming interface is shared: the WLED block sits at
a different offset within the PMIC peripheral space (control/sink bases
0xfb00/0xfc00 versus 0xd800/0xd900 for PM8150L) and uses a different
interrupt, so a device node describing the PM7325B block cannot be
correctly matched and operated by the qcom,pm8150l-wled compatible
alone. Per Documentation/devicetree/bindings/writing-bindings.rst, a
fallback compatible should not be added when software cannot use it to
match and bind to a device and still operate correctly.

Used by the Motorola Edge 2021 (berlna) panel backlight.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
index bca00b774bb0..18110766e292 100644
--- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
@@ -25,6 +25,7 @@ properties:
       - qcom,pm660l-wled
       - qcom,pm6150l-wled
       - qcom,pm8150l-wled
+      - qcom,pm7325b-wled
 
   reg:
     minItems: 1
@@ -217,6 +218,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,pm7325b-wled
               - qcom,pm8150l-wled
 
     then:
--
v2: split the DT binding change into a separate patch ahead of the driver
change, per Documentation/devicetree/bindings/submitting-patches.rst.
Commit message now explains why qcom,pm7325b-wled is not a fallback of
qcom,pm8150l-wled (different peripheral offsets and interrupt).
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

