Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975008;
	b=xNgY6x1XEVtiYQmIGmzbA3wI+CFLXpa2FCH6jjmj1TMShAKj8nGYnYwm57hk2kIHtU7P
	 +AnC/6XKxNT4c4OVS4ctyi8lN9yVNxUb7YMpTvn6d5eI53tBdjQV99dOGl6IiGGqfcNlw
	 K9Dnzr1bEhKYFioIlr6t4/Dp6XL7oCdlC2J7MwWq4dmA994ej5Qq6xHV9dNiTyODDlzXf
	 GODBkeu9AW83gL47m+GQEovN5JNaZxuakuIZIsF+pW+AhcxtXVKB1gDzDha1Vlmw0mhku
	 fKP2JDSnDfr1P9b8U7CpGieaF/glM65DGKx4Ia0C2k2zONxyRseNZRenIZrUI6WE5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
	b=uGK+bc8+hZlSSdIgKoLQlwPg47K/SN+pfHfiWPFD2E6p38JW15OrJKEEyGmd3P9tFcNN
	 NzNP1Jp5Xr4jD51j/CnoyLOLUoZzeL8188v1YY1ZwgN2IXNy3rF8T2gyL69LQAkYArBDW
	 GW9QH9a3uQLjUwAWujOsh49vm6rbc8YwFl+x/kp4DNggJFffEvGx0Vn76bcA9rpGc0R1n
	 04g+kl1DuLhi+VCS9k8zQJBjaVvys3jw3PAIMWIyRnlI0vHvZKpIW4S3GLqgXqkfxIUz5
	 uQ43WeOzmsej/pY2XKQlp2dq/0vfnsHvV3S4wn35WaXZCtNfmhyMRyQ6JX29PTHWh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D135B606A684
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D135B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrqs8pAs
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1269512a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975006; x=1798579806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=mrqs8pAsfeE06rh110BSY0nBGoJlbApaHj3CXFuloWGxgl6cQbdUG+048+vpNdQEeO
         TplB7kQju46RP2hy4gMKzFxzHkKfA4SoUfajYMb8iBFr99RogkDBXC+Fi6OHK6N1hijH
         pYgO3j7qTMKvq7i+QnCwzYQWtfM7CmT6948QGcpMMRDBnp8n0uP6JWngfsfGf5fKtAUc
         g724wHncwHjyAV5oCCRuWCmPj/b8amSyCOZ3QqlpmdUjex4XHdAqtlChtLOk6Woc7o+n
         hq393+MNrdZgyecPVXtKwVLjyudMvI4KIMH78Mwj50McALEHDRGDRZ1vnI8X8J8eOqF+
         dwZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975006; x=1798579806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gc+vuTvgrU60Y1vtx3T9i99PLyVOM9lmI6WU4diLJAE=;
        b=ZpScketQdm7cu3m/a2zUkJh7cafrWcQYv7IMCkqmVkbXwUVesexeq/gJRSXP/IN+oZ
         7036fvvySj7KuCpNkKc/8lQCTmOGM7NkbX20bXOjwB7zDRDmfqgmwF0W2gcU7RhExJvl
         3jiaXQq0h1ukVOxKdcMcZ9eiRn4DEa6FjtW+5YN8CeIcD9SIexoWQ+tzY9AADHSb/rhs
         CN+pBaBjCiFmtxbsNGvA8QOpq/PH9T96X87quD9NL7jEYoVX9opL55FSq1Abup2g+cC1
         aVO16HD5VJqrrARadz0uqHIXmJcz6q4iwXlk2lT8DwFdBsOViy97biDj3JFMYb/yorgA
         icdg==
X-Forwarded-Encrypted: i=1; AL+hErEpp+Os1EdTWd61q+UtXSJL1nHCJ6Vy+inJAy+HngG1FfWUwUWaSzeaaL+ztxPdMBnYDPFT5LWCBW7+ayXc@vger.kernel.org
X-Gm-Message-State: AB4q+uF+YVOkhtQ8PwUeONrFL1rtOrjM7wGudmySY9VnZCC3/kOkPVMc
	G/Q00qvto+BG9nPMH3fVlBb6IF7k29tJEM6O/tpqkA/a0KDkQ14mgpVf4Ei2K4dtRCcGMPDXOji
	Q5uOalUQW
X-Gm-Gg: AZFdTZduN5K+E7fXuJhRt5GGAUxzZ+4K1uWSuYoGvceRwfMN4PqfXGrKRJYimIep11G
	nHceDPS+74AldBkg9SzMZ9pq2lR0J8xK3HC6s9/wEfx8Mjr2QNkQvGCcgRVVCJHfPuSEF5ZsEkS
	uBL6grSYt/okuHAxFRD4VPTjSROIg0chKLkuPNTk+LE9fPazA6eDj2Ta+7LJxUHOnON5Gf1RkLp
	WYeYawS/wPEaeBZs2rrFKYsDIyDbH1lU0QRSgFVrYutNOColG6fZ6AGg4xOQVpvdbbhkx6uyGN+
	Oz1JmZaTtvp3XJFxxoJcGrG/Gl7z30xteZGw80Ox4hFNyaBkFW3sWXgM1fXE9X3mGUd59EpExCY
	cOOQclKoslqteQW+FLONt3DloQ6vIUw7MzUpGiyNlzXlDNEBEmarK/c9HfmlPtAa6NZZIPFgRXz
	xWq6uof1n2nCN6sTuQrdNJIZAbp8qpXOYLHKI4Ynx+MYtELaefzfwvmjxCVBmmicEZQTcYpQQWF
	8i92UsJFJ8t+oQJblhDYhyhuTKJ/fXZEDVPHK55PWt9QwRneH4hSjIyj0HfN32rX3DDfZxIFMQt
	mwReqpfrotRXtHUogM5ccWqJScbeMuqc+z8wPTip4CfWYYMDt/KVU/6cXedkcjAFOESELA4sMYx
	ViQR2/45hwen0aHZ7vdoWQF19RhRWHfVKAnvVWShJ8jZYY35+nuA1kmbvZqRpH7wL2cmpfDKcUc
	7G5WFVwLRxO0XmDp5Rah9Hx9Q6ef9rg+n6ChvZeRVz5jGaD6tTtS6C0fNhU6NIf5AcUe2Dvol80
	aAaaY/V2xBYIC/fmXuVWFJ8T2jCkCRlBLj6wfhWeROzflv27S/2RjNnBvLAOjufEaB3fmW+B9V7
	0GOj3fg+BLV54n2FwD4/2ucX3iZilSc=
X-Received: by 2002:a05:6402:f07:b0:6d0:fd2c:af60 with SMTP id 4fb4d7f45d1cf-6d2fa0cb5bamr1397621a12.0.1797975006207;
        Tue, 22 Dec 2026 13:30:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: clock: qcom,gcc-ipq8074: Allow the USB3 PHY PIPE clocks
Date: Tue, 22 Dec 2026 22:29:59 +0100
Message-ID: <20261222213001.1600696-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

The two QMP USB3 PHYs of the IPQ8074 feed their PIPE clocks into GCC,
like the two PCIe PHYs, but the binding does not list them. Add them as
optional inputs after the existing ones.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
index 1c9854a5c5720..75047c00af317 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-ipq8074.yaml
@@ -32,6 +32,8 @@ properties:
       - description: Gen2 QMP PCIe PHY PIPE clock
       - description: 300 MHz bias clock from CMN PLL
       - description: 461.5 MHz NSS NoC bias clock from CMN PLL
+      - description: first QMP USB3 PHY PIPE clock
+      - description: second QMP USB3 PHY PIPE clock
 
   clock-names:
     minItems: 4
@@ -42,6 +44,8 @@ properties:
       - const: pcie1_pipe
       - const: bias_pll_cc
       - const: bias_pll_nss_noc
+      - const: usb0_pipe
+      - const: usb1_pipe
 
 required:
   - compatible
-- 
2.53.0

