Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830368;
	b=UneGPHghIOnAQXkF6WVYbEnBP6QnZCst+kNqU23dF0jagCGGKDM//V1oP4x5OLVi+raK
	 Nomvk2tx+eExDeCR4F05UVlzNNrSlykNnIFkSW0MaF6oSRRTPQHXXzwpF7gSJ+IFuT0hV
	 zvTyf46gGapM+BddgSiqcAw7f24k6gM5YBvqwqrz6KewiXw0QvrakLuXYMfAlrhHPQ8LV
	 XajU2TSj9b8QTYfifOJJkER3gDmAPMynPwwRg3xrcFIfPFCBNSQnulnjtXoR0N8Hymt6q
	 +c9cEIKYBzLo7MVWUYrjM77UDO5CbgVWMb/dl8dPJCQ7zqOiFCZzyVgnw573yeNlkdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
	b=eHS/nyzO9dZMMueoODTibv8uyYTZ735wUx8V1LlTZmaObpY2GKZCzAZ8rQA+wokyk7aG
	 BIljOrSfoborsInGTpNvY40BKpSDH2Vh9QF2R7VVxZz0Y9UOZfHprDf5GVv/DbjEuCY0I
	 CcNey/uU0oRTM2BOEluQoD75rvqieIU5vjdMK186blZfATzuRCcxAIP6AGuiYctgiEPbT
	 j1ocoVeh0RptfR0KrSFzA6OQ+bt51VUgl4nwdOdFWhYD3NIanSq1eZ7rSxnTSPdNcwor0
	 E6FVNbKGGHNFh3fx69k7xQbVFEsAnR7DbD89XkDA0OMtRS2a7F00eShJYvLFvOPwyTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="EGU/Zx3r";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE88606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EGU/Zx3r
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso891536f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796830365; x=1797435165; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
        b=EGU/Zx3rq/OFQO1VRKmu/vW8lyihi0CkcmTgSehebl3sNeG3yAZ0XhQj0FI+rNZVFH
         MPX4WZZwfJ3xLvx0XckYp1M1S4vQd0zRE04kvH1N+ojskVcd8Xboe3izKA3ITSjE5MS3
         XPMjcKihJG7rpCywWw4naD73zpHUrErjrsrHUp5/SNZk+MwmCQfXp3ghotwsHLzod4ye
         LtT013cVMEbsKGNVVmMAl3DlTIU2/FxT0wOQbbm/dG27+5jKKzuQ2/N53oyF8FW8cc8K
         YpT2NV6nccrFemQTYpWchlC/xWJDunC0vqkpKOauUHnEF/36nWpEi1A8DK09isM2wsst
         Hmfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830365; x=1797435165;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgHFwSgDf0BJVicirfEGbivLBac3OIc8NTnnTk7zocE=;
        b=SaJiBxKOTm9sjhiru6alT7XNb8tQN5i9j5YIcJ+W4MB3/LG5LVPTC2zXLtYOV1wQOj
         id3IuvHGKTsAO0CceImnhmvBODqbq1m4UfmbRJR8mCdeTDE1tcAqvn+43ytoH7PUBqfm
         JCmCeaNs2bYgRWNg1JABVTWOh1TEEb8zbgfq5cp5wdpkoichO5WKtIptEWNIuemZmE/4
         68V4XU4ISjg1i0v7UreLf1LCTN1oa9aNzxa55sj8fZCnVspAI0Ez0qeBUs2vVhLTp6zE
         TMbhVmBMl3KZ8IAIuNy6Xn0t8HauU+LqFDY5OSUotOxrJDVjQtr5yDhSbj/hcgyKqEW/
         TWbA==
X-Forwarded-Encrypted: i=1; AL+hErEYGhmUs+HlmPSxfeEJnkta0KHiBWQlzNrpUO0/0/KZ2OMGWqGU8UVlO2AJw71ZhUBammRPX2+0Aa0/eOcO@vger.kernel.org
X-Gm-Message-State: AB4q+uFCe26kwCZe5EXBT3z+R/bTVG1fJ0zEzrz2LwxfoGd+hoIY3Tzl
	dkTyT9+6MDrxQHNz3BcnPZalMSWNsWuXdsMlDV9/V4Ls26eOcl6JD3jrkoSsul74E2o=
X-Gm-Gg: AZFdTZedniCq/17eHnSxbTIU+C/IZ0nsd0uS001UdrbEhTlNnpZLZWpaY5sXiDQyhxz
	XzSCG3GNoB6kqMpwp6BqqOAXUmckf8bF2H/e+JN7bHiP7p7io6bnOnXxmww+ZMfHrGcXIBCrWK1
	EXFZQ94O8YhpXCHMYZ6I8KbQTh7thN8oIqeX9JttY/fAzJ+TXpZpStFB0NdgA6vS9lvvV8dVu7f
	VGFUGB1oQ6vj1OJfFlCxbM8crkRcoaLkpUr+YyqItU3dTY0PPQ9W3JEk8lutz9IKZzOSMlySbAp
	QTLM1qXIlPmYncFjp4053wyjPHWYijEZtjmJ8NA0BAG2a5NiH2txxOZvXnU5VRHAHwiIIGa1jTJ
	kMUXX7uqgpCLfkhlG8BXh3cPIaOIMHWCQcjn8qzm0aEw9aymPJ3D3zTktIv5vZioimDRPMH4YRb
	EHXpJID/meNjEZe8hXGIgkT+QbREIM/mSgOgv2Ssx/9rZtzuGaYeohvl4o3PF2ce9ey0f5/E4v8
	A0BGaxpu2rjCqC79ZokWnDZII1m0FMM+vi+Is0DGf7AL+sv34CmaKq33OKkQX7yG9Ddr1SyzDgs
	4I+rlhtXmyjUZ+ie8G+B0RPMY3LErZiZBprhelX1TZk/8D/znVs=
X-Received: by 2002:a5d:6f1b:0:b0:4a7:9630:7b57 with SMTP id ffacd0b85a97d-4e04a0801f5mr5851247f8f.44.1796830365166;
        Wed, 09 Dec 2026 07:32:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7294179f8f.2.2026.12.09.07.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:32:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v4 0/2] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Wed, 09 Dec 2026 16:32:41 +0100
Message-Id: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAJl0GWsC/33OQW7DIBAF0KtErEMFA7ZJVr1HlcVkAslUrrHAQ
 Yks3704XbRV1Sy/9Of9mUX2iX0W+80ski+cOQ412O1G0AWHs5d8qlmAglZrbeQURyaZP1zbKOl
 7kCMPNKVeUksYLJiOsBP1fEw+8O1Bvx2+cr4e3z1Nq7c2LpynmO6P7aLX3pOZoqWSjXYmtIjHX
 aDXngdM8SWms1j9Aj8EsP8/WqBK4aQacqZzqNwfyXxLoNwTyVTJW4eAHZKz+EtaluUTYoq/D18
 BAAA=
X-Change-ID: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2293;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=685GbcOYYtjgohMlZHWgQxwDOkfxTvOtFALPdflkf6o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGXSbjNeL7XilBQpygiXN2SKir6qJPuDexdWOajcF
 OzIz4jiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxl0mwAKCRB33NvayMhJ0auFEA
 Clbb5fZ18zFEZ/ALwjoR7NIHoWsdz56d2NkZl53SXPg3w3Z2vs7nD0ebE2mOjwCSwCtVUNKl7QYv2r
 Vc/L/u/BQv7skOZBogUnJOs6RGOste+GCRqg8OtbmtNxaSPuPC0Pwy+3T9T04SrU3odeZNLdawX5pL
 qEjbIJy3EM/5LufmiAaArw3pg49ZNFdQ5wZFPQQ5atturw8/2vU25sti0DxlsegWXI2AtlSkd/w5AH
 HbxS73O0G2uatHcT7TKnppu7LvAVX6lXE+8LxIqAmzfaCLyD1lZxs1Po+apBbpzr7xa8Baa/AORP1g
 1nnauy/rErN/iz8ORnPhDtKwTfw9FtckfpHpEGTy6AX/cwR6QhJrcKY4r+lLqtf1uQJ3Bdund8qxzv
 Ux8cujBjxbqA4K0+4P2loJYw42dOGfYjSNCqxTy5m0+zSZAP7yiDo+2eqXy80xvgZtYkO1VI/AnmyS
 4/yOeCQ715/dywZ4+rHh6tGDgBbTlfisW5SB5b+ye9BNTC+G4diWjo2tN1I+m82VVAFEhmHH+IVy8B
 AXrcwVZ4bSkQ8lCZQ7j/3+oupyOj2lMBdiBgzmpIJFv27DMfZQqx++28aGuANsIeSNkJxix11n3kX3
 PyC0jinxB0P4pTWqGildFj+MNnNOkVU/J7S5vqfnim1aK+vWo7gE7DKBQQYQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

This patchset is forked from the monoliothic v1 at [1].

Without the ADSP firmware, the resources available to power
the pinctrl differs, and the LPI pinctrl power is controlled
with power domains instead of DSP clocks.

[1] https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v4:
- Drop pd_link from context since it uses devm to unregister
- Fix typo in patch1 subject
- Link to v3: https://patch.msgid.link/20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org

Changes in v3:
- Fix bindings according to review
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-pinctrl-v2-0-fd05c8378a08@linaro.org

Changes in v2:
- Simplified bindings change
- Driver update to use all power domains
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Bjorn Andersson <andersson@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Neil Armstrong (2):
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domains when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           | 10 ++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

