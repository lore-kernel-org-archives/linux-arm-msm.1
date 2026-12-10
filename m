Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919305;
	b=ynikdv1uTN0e9qDwKaAhTp9Ceou88QspoJdqWNco0P9ez43lZt6UfwgL9GK1aP39s+M5
	 /p5TgKBHoi5EJvcY6aqKQ/kd+3W2lKP7YyqORFvnFWypGH8g4wUF59Wzb/M0AOClqfdSO
	 2sXe1y2NytvFWCtY9T2fv3de0TJuR+yKIVx385AUbi+jTAtjcO0M0rbkksKDWYQckmQbn
	 +fXOFjktlrV52B1lh4lycrfNXXmdd9Ut5isVM6zMQdt5PQV/rlz/qh+dEgqP1/g8kkHYx
	 eBgoFO5iQ7SaMZYoY1WICbDDpHL9julmO+uTlydqGZVQu7LyXd7c3kC/Wn1UpZdLbuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
	b=0unZDoco4sEL0F7+zK0HVnkL5yUytF++Uw+fn7r4+io2/wP54zgOKkWRzeipqM2uFxnE
	 /VpgCRcY7G1mykL0juns4VQUbkCTol4ACui3PLUrtBffodt9Lxthd1h6v8gvILs09hzEZ
	 jnNcQHywZMKEn2ZBEKtfwgdGMaJEA6cvG1CT0qqRb0CfZEiCy0z6aSEkmHv8TmruNRtit
	 ZCMAI3JrsYxJ+pK+FuiITTxmoidNfHYHtQE7lZ0taUTWdqYYylny1sFt4HmcHtWBbOZLS
	 uV0BKC/xGGnHzO9F68aokEAnBp9JpB7IQzBMJXRVmv/jjJYowFap1SX1KFWfiJFgxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820EB606A68E
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820EB606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=PDFT63d+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so6145665e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919304; x=1797524104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=PDFT63d+yG+9/oIM9TNyuvQPCMdCXck1ORhy3IwsHjSl1C1FT201Z5EKoCgjxYYTQn
         Op65U20aMOEoWklH57QYp5zmzpdTDBqojGUDaYMdete1/UTpH8+Fssxw6SY4OKKGAUb1
         NFJ0WldsZtrCuWKwADQlPE80PTH9jkV+u8s7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919304; x=1797524104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVv0R+2fu/FlCRgbTKKmnFVoMypKIhDHlCjD04zWn8o=;
        b=KW5HduwVonoScjbsQv8kcm7ghs3/6Y5SojOdkl8WgmzJnukdV7Oh0etBnYLyPMNpkj
         CcdJP32GOYj0UXwEqgtHb7Nq0+s4tvbxr0FJTmSmw9oRKWcAhT1fmIKNXbBefWrKsU2G
         gh5KYZbFdXVSROb3FDe0zKBrHWHJ7f4z0Ly9TO7eercmE5Kd0pMfSI60M7Njj3qH3C4z
         BLb3R5WFNZy/mDynX0n7Kp/Eyw5PY7KnHArDNcpHcSpUHruzj2Q8GQXcIHdWrxOLsBey
         bp2zPJAFrRMCOqxurTfQIS+je8ydeVfKAhXJlf9ZqnjdhLniBYlAvqzrY8eX6VGvrlHR
         dR0g==
X-Forwarded-Encrypted: i=1; AL+hErEA6TZo2m+Uc/9sSWVGOCpV0mK96bR7f4HBbeH+SlWhi3GXN2spiJXxcORoHkwh2xdKD0CA8hPld2Py0Tyg@vger.kernel.org
X-Gm-Message-State: APuU4Z/beHsKFvjgQA3ijweqvpo03hs2Xg2VSLSZtxqKl+WelfVzj9Iw
	P4bslR7r3YvrA8DdW2a2FUsGIZ5SjDmbfdyBZYYvBwsyNW02J3G9iCAbByyaVu1LM9o=
X-Gm-Gg: AZFdTZcntYfn/0OvivEtmbPgKny1IIqB+Xmt4SXG6AEoljMixzdQVQk2+oaeTvTlbuI
	LiktwcznAcXlQKuFhVqY0OBSeLGKhkfhIjNGv1DCxldUYqLqn6q1jrvzTnEkUrtt4Serdw5pFzI
	C+KzWyc5vURth74oRbHMVjw9X5cMG0zfR0dDM5yYKZvRXFh76mzcneYF2wmgi8RR2FDvhhcrWKG
	IF6pEaoeT0Umt+IdCo4M3RCWC6tCZsBrcWiJ97BJ1xeigrL2wicWOF2jgytpWyhWiUeZ8B3ei9b
	u0zPhB6an4Tid2692x8lyQLO4hTS+NgvNKdnkk1J/f62YmUBYpFo5rbeUYPhGmhq5HT8TwCjb/2
	kxOAoKvwVu2O9KW7nS3wyxbxak55LkyxLm7LEJrZ+z+rk8U6oEOrOva/bNr/iv0GRipxnAzjR1X
	YevbXHg2aBrTXWK3FyEUp1WTSZyihBTgUTWTDk/FjFOnFwuV3DY7VQMDu/4yO3xCeoJfkMomNwB
	f9XKlLvXuJkp25XTg4Ezur7gbNw8BqtZ/whU2ngOVCxZRjaaFpuNFM1z+A05QfgE5Fy/Iz7rqQq
	mqhNkekFZ+BnF5ret/bd/MYGrZVvnjXt5RKO5A6F4JsPOMkyrQuJvWwzvAfyFn0=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr18894755e9.5.1796919303754;
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:03 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Thu, 10 Dec 2026 17:14:56 +0100
Message-ID: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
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

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
from each slot. Right now hw_params turns down a 32-bit width with
-EINVAL, so these hosts get no audio at all.

Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
widest word length the chip has.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..cc76000c0888 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *dev, void *data,
 		wl = AUDIO_W_LEN_20_20MAX;
 		break;
 	case 24:
+	case 32:
 		wl = AUDIO_W_LEN_24_24MAX;
 		break;
 	default:
-- 
2.56.1

