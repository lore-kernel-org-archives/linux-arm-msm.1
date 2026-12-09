Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854071;
	b=QgSmJ5v8MUrQQ+GessAIE+g3xp4rX2pfUI+kLZv/VZNBvwHmk13e99qKMIRiQ4m+Wjcd
	 03QPxR8pCQNNZm4UkR0YLaRYBXJ3xStgJUXV14hmwn0s1RWG4+WtLvfZuoD2TLUnUb0AX
	 KW6XXlg3D+01W3TAnVv5SBIASUob6xK/hJa5cYx2BG6/zL+Pxyr/BeMhAfLbTAsGOP3DG
	 bPYA4SGxKoHQFFWpGf+sEEUK/qBczIwJueuC1TNstByoV5Eb1Phl2+QxlFqwlgUwc5MuM
	 +1AyoVBNzVG5aAyL1INjjnwPFF6H/K7MQ7VmQ6JIntXBXF8IAcL945n+i4Pxpk5Rarg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
	b=NEXP18dE0vQ0me/uCfkR/nu91VTZbBvUS4I8zki077t4L0KNIRrPeotOmYmW7vw6TYRz
	 dGB/YNk+b3d3s27kV7jFnRLW4Y5r7F6Zd2wdacSyGonbigcQ2MYiBJ8ubJ+HZgyBLFTQF
	 jJRDSJLNV069Uf5LvzLsLhs9sH97HEMtMp4NVSo0WEHquQDdKLEyyfqK/q9KC4RDgbI/9
	 p470Y6ZNQwN53Aj5oeJ+bhLWj4d8SkMmT4dXMTfGYiYXXNV2RSqEuZbq0AnFaL/W4wVOu
	 SfxAKisxJc021khSgRdZdUPYkcOBo8pG425SvI9rIfM2bIQH3GY0IGkRvhIWa+QXaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB07606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB07606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5587af3de8so241255466b.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854069; x=1797458869; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=NXVZOdZXogVOqw6/f+N0BmXQApBtkHFHAdyoTbfer+3+isAklxRYfCUuHsyj1OaVKp
         Tp/3GSgBZ9OaadpDw1w/kxfZkxhd3ZW0sipN3MrwSleugk7X1QBQuW3zpdywjuksjTsL
         /c51RXTm9gyk97mA11w0Zbd+/5H6mQK1SWskrb+9QDW/zVLqrup2qUZsHLaJJl8fRWrd
         cZ0oM3ZNGIQkLwI9+W8e+ZftPZQllDnNJx5wRPnMOidHNp4L4tK3SvJ83wCWpXnNgWzy
         jwsc4hN+HRt46TR4+7fqD/0DPeqh7HsZKbgUC/dsfbAY+23w6MYtvE9w5F85gJ5drgwN
         Hs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854069; x=1797458869;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=kB0SY1Cx5p66CItgP9JTXu2M56LyCll3q+IP2CeOByHSNoFt8RfUy4EzJ/Mt1EaWkZ
         9xAtsIs5EKKHQdfxgbOiKKuddg3cpwjs+9xjI24SnrfxMKs3eUHTNYfL9cJbHZTXbg7d
         Z79B73ypKCjwtad4Oxesv9YAu9KEf2J5aYS+UvU/+ipvabHAqrbsiKmcIEzAbQpzqMf/
         +TeDLfyz7NJMwcg7eVQWS/iw3gQGuLEtQ+0vjDA5wORqENlAhMDXTXnlshdtUIZmXcY7
         vYFIayMors3PbP4v4yF5PdBVbHubtvuk3BlpLFd79SZopdKWQEFyekJjpM8xl4dVEdRL
         tPrA==
X-Gm-Message-State: AB4q+uFwX2Sj0jyj4kUKZUHxGBHkeJ0IdEow3aLBJqNaLe9x/mQL/aWd
	85qXbSIlyOZ4MvgEyWcm8/smwMWPuEc1kRU0fueZ6p8MFB4ZdxR+IxdNzXw+u6+F
X-Gm-Gg: AZFdTZe+sN9hwck/V3B2+wXDUBf0sbuJXkNppQk+BKoPUySIxf/c4k1Nnb3HjTGamMK
	Oi7lWVnxg2M5HhwGVxCzmsbxHdBOM7qwJ1HF6JP9DKVRZU4mgk3JuSGAy0q1yFF65n17CmdKOCm
	qCGVl0s5tfbUloXU+0B/2Ebq+DcwIqISztEXHOSLhseefNNILcY/zCv5BO28yobwqydWqv1OQyU
	+w93JMYazlFlvPZkE6PA2PAG3EGzLee5aNmLxFUhnEEHTNuIZLPjEQZ2Kxk9OdeEptpj4VnOt1V
	49g4VYx5q3EL7RbKa+MZTbhesPNiUInUK/a/dPPd55kPckjcSwOa1kgpK4Tr77KAeG0Vs+Jt2Hk
	xsFuVYou2aCFFRKZs/42W4T8edtYRPgAJpRitCN99X1cSvfogBHvvCMYv+wfmWHxPar4xFxkmWZ
	tlRtUTzz35gJOH//oeSky2fnHAw4006tI3ETlUxkMTIdud+MI6//AEL/GeJjkWyYS2j9gCYjPuW
	auo1wIss8LVI90iXhO2gmFjbgPpatgPimc9hTHloyyG3vypinFRWVFbEyJZWqM24yqNcfx+R2+h
	iPHuVgnZemWUzZruBNmqYqNTNACDV7EPrQEM/oskyJ3ciStsLyGIZjULQhfL7t+8
X-Received: by 2002:a17:906:1710:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c5596606a44mr257736966b.39.1796854069344;
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:39 +0200
Subject: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 7abf830423dc..3733d1244833 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -686,6 +686,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

