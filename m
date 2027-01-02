Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888956;
	b=GuzexVjcvjj6HGWnC6u1vCHGlCfeKQFzBL2NOXhKQS444J8zgyMO+lFZFt86pzY3ny/z
	 iX3NY5UKhNySORIDo4OPksZvAtuA2l4dHprrrGugKkLdF7UCfjyhYeq+3rX8GeA3U/t+w
	 nQz7ohXrE4wTkeFq4X87DnzqCxA3mnEPZG2QwK3PGlwXWIHjRTJEXNc/vjHfihs20Mmtk
	 Gcdr0ink1Pf9HOv0zw5WWReYZEvso5wqJ1ZxjuWDXFRRPxF3BuoVesNXc0l7ZYmhIFvNf
	 SICC8CLk39zSsW+7dmnX0mp6I1IqwlJ4CRyIHvLAUOAGxR3Z9xIV9kK2KBsa14mIrdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
	b=TF+HFmLOXwdwcUMimc40P0gXBVdE8moB3AkJ3wIJBS+gsqZmWfpW+ryjnfQjKEpYYDSZ
	 DPjAr8wFmgi28voZhXK23ftFtV8UVwoDL7h3m8gt0LDfqnUIgWgoeq3/WAzvnwtnZu+mQ
	 0V42OxNMmkt0PHT7zSRcbgq6ZTNvSs1EowLVdT/dwLjXVOrodZ94UKZsc2nEui1BIIm9r
	 d2c1G1qHAtumsvIQSFflFD5TG7SFHesJwcFtIXU3sambxrFrRKc+xIwAfz8ig4mG58ecN
	 76qmXKOCxsuBNQj/ltmCmLFWEALW22Wvwn5P16PLOzSoauGVoN3elg41TW+xwHryjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVkEERbi;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1F1606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 11:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB1F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVkEERbi
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so59355095e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 03:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888954; x=1799493754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
        b=rVkEERbiNRlVPxU1FyqGrpzxzManlDu0eWLTsOZKQIH+2xMTJxGnz8d07NnWAMefl4
         +/TVpSUndGgEVdP60b3yp3LUstcHrRKZNeqdNC2ieO1iibYHlTw/Wuc63EEgP6e6pFlZ
         ZauonTtPI0ZGQtqlF9/4Mmrt2q1FfN7xylCo0Zv97ygeJ/qRIAylwvzS1lJHKy9DGa39
         lFXGU+lU0HGexPfnXsMVIMrMv29sSYIqp2lzoc2DqQkSp8n9+vAOjjr+I4xfGICET8SU
         IF0pLVckHdfENbr31CC/suWTzAZnOK8G8loVbYZo3TJa66ajZS1kChlFfJwOxumDKZt6
         3NSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888954; x=1799493754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5u1F5Pga+n8MU3tPrfOufdYIDVxsji1Mz+HmrSyCTM=;
        b=h/Gb7acvO1MZ7yPXBpPtkH6b4+RRB2Ty4DMJY9ODQh7DGiy1pJAkwnKUFqPz13s0MB
         ZqrufVqrRr4234nRmf+hLe20DqPDMR7E2f5eSg6tspqCmLQ/BCXMZAr8vE779I4L8qmF
         djkwZWGS7rc5tpgI0mPJbV7KeHUqERuRvzKHeBMYD6XJa9f8ByJpv7eqJQA2HKwJc5ZX
         K6CGJHi82MzXo1Yss3ihQdXl000XOQkFJZW0C7DEsKJO24yE0PZjTExfTB4IdcEkR3yq
         QS4ZgiNkhTmQnAVooKHsnhokYI3vV14xuN6pkgNVv7M/tVIF9WrzTUk+mhecAXvNSEYc
         meRw==
X-Forwarded-Encrypted: i=1; AL+hErE+Agq9ShGuSlaGFS8vo4KwV+yzj+6XnGMnixZSGc2r7hVgR5nfgCI1lULg97FAqnNeGNiEwRlPZLtE1yxK@vger.kernel.org
X-Gm-Message-State: AB4q+uEjoUfYwwy6eIOs0CvYF6IR2Vo8M/VDn9+ZROsxAflqRZkiO30l
	fy9By4cXEZMsPCj/gDl5+qLIAi+z8BBguem2UUKiPR8GczcjSt7jB7Hh
X-Gm-Gg: AZFdTZcCKdu39bmxUBcLWk69v91W8b24h+0vGdL77aiMtixPKhJ3xX7C77LPJdJmd/4
	ov1/CM0z+sl7PWTdupu9sNo0Ap+LLhaMGRL5a8ItWXM3D2mG4lY8FdUGWwDDfnIK1fl5egY/YqL
	VBgXjcXMGO0E2B4cQyVlovVDoy2pGhUNah/M/qkjuUnQbO5BQ4bTwzUwJefjrypWXQQqgeYOvF5
	51iUOdO5AimjsQ3e4inCAQXuqX/5TRKXDoQPG5yaQLvSTXe0X751Gu08goN3vk5oUF37wumZbW3
	jGaNQ+l3aakQtaCeQux2Kdiu3MLH3nBmYDHzS3hTcx0z3h75dpq6Ybf5OiQkJT7jIyXDGdm0MLU
	BxCrfRmV0vvM3/V/g0Pyeu06r/5+9NikBH3Lm6RlPk3P4UiG4C+qfr3xhjwkddi+9WhCYUB9dUO
	86OlYfTM7HQ/pF4r0EPtQQ4zcm6XP7Trk7WvL5nDBjcqbqJK25g/Bp49bF7KBeLIlVhlTw3d3gc
	1/7c9Fodk3dAFcR4ulm+cwzH74vYIfngDtJAziEJfz3VrgTACbOXynR7I+IczNrYhdrkuQAPStA
	URtu5j7MkhL1AzyzAz3BA1XHbe4p3tMAfqQ6oz5UXGzS
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr551319135e9.1.1798888954109;
        Sat, 02 Jan 2027 03:22:34 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:33 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Add Xiaomi Pad 6 display panel support
Date: Sat,  2 Jan 2027 11:22:18 +0000
Message-ID: <20270102112221.5509-1-illania22@gmail.com>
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

Enable the Xiaomi Pad 6 (sm8250-xiaomi-pipa) display panel.

Patch 1 adds the xiaomi,pipa-nt36532 panel binding. Patch 2 adds support
for the Xiaomi Pad 6 panel to the existing Novatek NT36532 driver,
including its 120 Hz, 90 Hz and 60 Hz display modes. Patch 3 enables the
Pipa display nodes and describes the panel supplies, pinctrl and DSI
links.

Pipa uses the existing SM8250 dual-DSI path, with DSI1 clocked from the
DSI0 PHY PLLs via assigned-clock-parents.

Based on earlier downstream Pipa display work by Luka Panio and Armandas
Kvietkus (rmux).

Illia Novikov (3):
  dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
  drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel
  arm64: dts: qcom: sm8250-xiaomi-pipa: enable display

 .../display/panel/novatek,nt36532.yaml        |  16 +
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 122 +++++
 drivers/gpu/drm/panel/panel-novatek-nt36532.c | 468 +++++++++++++++++-
 3 files changed, 587 insertions(+), 19 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

