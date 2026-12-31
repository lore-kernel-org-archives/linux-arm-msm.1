Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704853;
	b=t0eIfRVmDfziPwiiCx3ndn7oAfVMz0fW1DXK7qRzgwzkyrsMRV1U8LSznKNIfLdKj7Wf
	 mSgknIEPrrQ5tSedWbhz6tX+7nydLvf9Ub9rZlGh5pl7YIY8rHvmX8oVhIfuQ7USLm6tr
	 5JnEtCWJLObjV/ooOppsJzkZ0Kou9983YRyjtJx4ax5QsGBiQXWPdjPCGcXcWdmAQ2svE
	 ixBpVoWcSQWGfAkpo62FstT20s5bpihZFxuq+9YP8+dWAG8xqVuC00b9nu97vgA5yikzo
	 hWcAPzbCXA3NywW68NkVEkciTYBsQf4PPc4wE5L8jO9YSdEvitJvnxfXqhG1q+kaQ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
	b=VAw7qJrWcUPasgwIB5Fv3fDmUvJzpGUf0PzT1RL+xM3G5hUlr63OgEJ+FSznHt6zn30n
	 4GyQjLDkQy4gf233Kt5JopmRhpoOfup7RLLeGmyhtfPVfVdkARhDZaZdnIq8rC2z4ivrY
	 NcHRvlnV8IYklU95pie+ppqPoSzRQNlGLTleg6hYZjapFeOV8LN+72p7giMKgr2efRVyf
	 wftpHDLMOqoLT4r+ChoSG++hNCJTxHGZHjYvuyUvjOMbmk/x1nqPmH5j3sIUM7HZcRRmA
	 y5BIJo5l42moUtjBcsxqOLUGGd7vQtLxQ275rEnlu/TtT8PX3VD6xHmnXPFKN2Hk7Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E15606A6AB
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E15606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=g6nqxAKC
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so9404995a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704851; x=1799309651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=g6nqxAKCPWgNKDIh8rTvx/CMypwMSLdxLRnrdVbX9OIvnzk20Sy5VbSst4OSDoLFQf
         TOJUkrLgACIz/oEerNWnKnw35VnHnBBV+60s584xjLP3SQi1z+AdRHRlYBv9H0IdZQhI
         T9IBteXJZndjTeXeKBHnOorj+/gAhhWfI9Kc+OeBpMW+SQtIlB/0OiE65qEf32vrgxyE
         owSeUZpP6MurUHtTyn1doW4eUF0S1TFYr1uwUa9PoW3k03v1w3INqc1dBGWKO+xh2PXP
         dhJsDUk02kSagvZPe8h9D3i04u2h/bnjludFJTqdSLft+4Q1Cnwwre8FuCPEfeRDz8fF
         3MDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704851; x=1799309651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=aHo+w3woSAtj9LfRgC90xuJDtO+acCqLhJNZ60XITAV78ZSZes92NUx1NX2ssUX6CZ
         ghd7hEwyUaaGT0yTuNVez7HxYWO4aJH0tIW9V26kjFVR1GVvG665S3wW4blEJKEjxY5/
         ZBZsWMhJZmEoZCje4TjkrPdpqntqX94ggIcpM/eD0MR2kZSuNJkkAnIgYow646z4+Jpx
         Cs4kq+Xob+xJFTOmhmWTQwXFkhJSCOBkB/ysJyx5X3J7cNsGydDRYf0oTz9pK/22tcou
         1rkmWZ0q03a3YKmb//DoUVux40iAhAz8znLzakN1ZPc+ILEA8lKgHaN/LS5U2wbpA+KS
         7m3A==
X-Forwarded-Encrypted: i=1; AL+hErErrk7byTrVhQZnGSN1DqV88DROYLzIiAlxjHQxMxBOy+f5lFsQL14ek9i3Y9j9WOGGu5k8dccRFdhPXT5X@vger.kernel.org
X-Gm-Message-State: AB4q+uG0YEr34WIqJpyYjcbdwdOPGQBomCgZA4eaeKpaHAq27lnqLXYM
	+QiD4gsUffvg6ldVJWywf11pC8EU5Xj3sl9ZwkFjwYIIlWos2pKsB8QOcx0dNauNpCA=
X-Gm-Gg: AZFdTZdgyW7ZX+i2UZIod0a7AOdcPu4jveapfHqqIPT+93ZGK+/fVeoZny8XbLZlYi2
	EmNdYcaq6Swx/ZjDHJqe5vJkIXaAZoiFy5bBhbAqckSw3nSU+JJ1haALgFx3BKIrj9v8QQb6Tqm
	/j7R3qwqlQJTo0FuV/LMBLhvxx8KnAIRYtNAaxopmJcQPfpywsujTszwE4wux9Uo/S9NemJzrFP
	DJdKWMzbxa+qROulYbdAQwJ9JB5RSTOHTwUMrvsx+hmzdGvi/wOh+LAmzymjSwdTyqoe8tIk7ah
	vg6wDN1yLbC7szzg+w8GOGjQcDM6aDMoa0fH+a1riSDm5zpiYkqgC5VzdDoPQHP06Cwu67F2OvY
	wApKcmFu8JvY0Y9cHs7uvc6KPyjQUejKYnQLelREHMXOEETi4SrGQpCDb4yAhBjXYEJWfeBR4l1
	r9VMh4mp1QnZWiatfKrPBFsiRrNgio8jeLGGK6NUiOCDRPgTbi0lzS9JJ9koH8qZOZP8ynJLHlD
	nKBPjneqUDIF6RIfxhFFOAfkM/AcnD6N/+EjvUfEi1gS/gHNBAZXnV3SNFZRWSPC9h5yc8AvxBh
	M58yB7pWbrlXEsCy8akt9APzEDElrBkhQFELt5QFjOM8ZgEv+KrEF7dWdQTzsNVr619O3ZCj2h3
	9qHVVzcK0fP3gRLemIPQJIIvEi6Sc095qqZMkR+bzApEOMKx+qGb3hrfVHqOoUzehl0ho7qol1u
	90adZ1rBSmIQEJRsHA
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr11416278a12.2.1798704850964;
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:01 +0100
Subject: [PATCH v3 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Message-Id: <20261231-px8618-v3-3-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vEtV52/8F2sIlj/b6nF2o5Ncaqw2YKh3e4tsnIC+U1I=;
 b=L4SGe7MI7fpp9dvhgpWfnG3T1dLx/2fZOA7tk+kQagjzh1VxUTgQNDVbT4FPnzAGjbDd3XA1e
 O48CzvwgrdjB/TahtDNCDvDcKgODOjTKsUnf3YJn/I4/sg+GnVbJT+E
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.98.0

