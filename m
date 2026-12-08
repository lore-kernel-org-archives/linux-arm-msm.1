Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739852;
	b=VyBAqqoKDtTSZZ/+d0CKOSikhQOq0y/h7VieeHkdqqJKXdU8LXbFFz6OC+gWaLfV+muM
	 6+COGktPQQqcgIXsZUEe4ntcT/+IvOCeMxzY1HvN4mAnskBIT5OSqNmfQ0hFDJw1+1ffO
	 1VjIjShW+EecPMCursujR7pjfEiAsxNOOx+dgzhnWXtaGGYFfgfdz5k1yIlGxZ3JDy7TZ
	 mhMEYbVkXMKeyzUvy65VHECK6eYaBNZwkGfCM4ybAiUidzgLL1VFR5S7J/FWUZ2fg99yb
	 WUxgey5TAlpModXu1czI/GRcZl3UwyCc6CdG2gBeX4XzmONV3iDIAbwy+UpCWcY0SWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
	b=wCDC3Jduv33eMfq6MagKU1GQTChxMCUJD1mki7UDt1mN+QxK4EEiibmIxusLK2uQi7T4
	 EidyDV7ABG7giTuyG8yQixYqInBrYFLjnIUdTAylOyZg9HUYH2+f+yP966OJVoyqeFHec
	 15qx99iTG8ZYo0a4gCml3LdvHKB686qJjeVRxC78XJp5Cxvu1FfPVzjjx8d+GDkYc/Qz6
	 rXB9GjFbfj2gvf0tclwKff1X9ly6Umf0KWfVdQHB1LhfR9h8iWGJnj2EcsuR6LVKdl7LG
	 Wj1nfTt6VIGg2lfN05UlegPHxTFHBpSCUmLGuJkXopJSUenCNQU3tyuKqFfDTTlDrGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFdWEvKn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BCB606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 14:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21BCB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFdWEvKn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so3327746f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 06:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739849; x=1797344649; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
        b=AFdWEvKn8wjQvFA5e30WafBkV+kj/mYDKTvigYNX+lgzEdtTxGXxx48WI/aHlaD2gu
         KDwUuoERPazuYkthEnbsHP9dnhNsgcD/x576exEYU5QTq3EwgcONKDksgQNtEU7jsvGP
         h531IFchSdEm5j+pr91kOT55W5QYTHYJIWbA4EufqppNmM5809IMAMyFTVX0joH/hLUF
         ocWunEtcnFOC8BQutwtrZWQgBmetrJzLLw1gUcSu7jEBqlhdLWrMsqhu7AMTx9dwTc2J
         4dx9NquBm2Gb2tF2ICjx3mTMU/Bwxm72dGRsa+D4vVmszXfhiyi1DhIe9ECm8d1HJppK
         GDjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739849; x=1797344649;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RRMKmkj8Moh4v3FYR6L2KYdFm4qxkQ4JOipQrXADFNw=;
        b=dsNMetgFJdw4tRmrDYoPjRVR+13TL77XCif/QuWOJfnCh8F6oEbkXzyBuZs77Do3S4
         hugQAgFiyZlOAoQVwuQnKMq2XvAxzKAJbR+E4NX/f23FJeTkWa9NlLCVkMSqC8npWCdq
         YtMcqKoZcU04FUc9OsjK9aKWIxEEEjZMqwmr8gta8SpArXOVdQ3NLpq3PE3iLE/i0T76
         VPVbykrkpLM2bIwI5rwsrL/jViuDDphr32wTgHZm6upK05ks7hFf23PECAkVBwNVyPjF
         5veWcRkPF75KdzND7MJfoVTSP+2Fu7nnvk50mHP8bWMidwWUoyxAvKQFwKbpxS0NWL3j
         h+MQ==
X-Forwarded-Encrypted: i=1; AL+hErEilgnEJ/+c3zGFWbxxe9BP+HNy+SVonvmLxVELNfXisqL0lUUEdQLXAfem9DH25DC5UkEqtSzXXXyTN/y4@vger.kernel.org
X-Gm-Message-State: AB4q+uEC5lw/ygTg/kCU6nIrmnO+D1t16lFLjzIg8eL75UYRjlnWi4Aj
	AGavdmoMFoFjk0DsPFExjNFbAYyrBU0M+1ZBVdcVJTH5iQi4H6ACg88WBsG6r29UC8c=
X-Gm-Gg: AZFdTZecfUB37sm0Mt7dzbJRwtl9uCj0ASFe4MUJdr+g6UUsNoDz1NZeujeYuo7zH39
	x6h9xbFC4n4Hm9axwczwz4ZprgAsLPWbaCLy030TjSlXzbOf94HtssGGlS6dVlkDiWMWY3Y523v
	TBaYYWT4rNQM7WD6ANSkszmgaDENk7kVaDF/tbiN6u66RwPrwXu+vStfHCGznc2SldNET9gW1hj
	Kiua9ssCq50Vp56GBWt4qfkM8s3tRjVG/WVpQpkyGLmIzx1wRPgEm5s7DkacvN8mTmLisAamm1c
	5E0acouSeLm8CwonFD2LNNqn+AQJHW0wHxOhBzfcqEJiZtpyq0CDvHrcWs09rlNx2m1M2AO8rEX
	eB9O+1qP3ToDQ1oU/QzHF6GyZFQkMHeUG9RloGAkNNeXn5SEzQ8kn4kWBr6x3c3LqwAQrG+pngj
	5jAj2UwthgMA/Y9fRYq2v+6EySQ6z2+iEyRz5+9njaqdtqKsiQ5Z2X7swlIgD2/oi7WjbTaeB0S
	ukvMtdahCwqjWiB9c/NMmujm3iwMhUcNy48fkduVakZFcXXiGmW/n0xojNPazp9ghJLkOG5Xvpf
	JqQ2Y5Ehff0FwS+491Y/HJ/mNM9YdxnBxUk7zvqevKbq3rEP6w==
X-Received: by 2002:a05:6000:2c13:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4d1e291ed3emr27953343f8f.4.1796739849356;
        Tue, 08 Dec 2026 06:24:09 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm32228167f8f.7.2026.12.08.06.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:24:07 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 0/2] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Tue, 08 Dec 2026 15:24:03 +0100
Message-Id: <20261208-topic-sm8650-el2-pinctrl-v3-0-e48a2a7ac84a@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAMTGGsC/33Oyw6CMBAF0F8hXVvTB4/qyv8wLsrQwhhsSYuNh
 vDvAm50ocub3Dl3JhJNQBPJMZtIMAkjercEucsIdNq1hmKzZCKYKDnnko5+QKDxpsqCUdMLOqC
 DMfQUStA2F7ICXZHlfAjG4mOjz5d3jvf6amBcvbXRYRx9eG7bia+9PzOJU0YLrqQtta4PFk49O
 h383oeWrH4SH4LIfz+axCLZhhWgZKU0U1/SPM8vMdc8wRUBAAA=
X-Change-ID: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2080;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=LutbiWeG1opbTjNIqx46v5lZAL0ee1Je7WxZ1Gfqua8=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGBMFYQj3phNmka40n+ro6v7AtcsC/jXgIZPST+8Y
 B0G5A6KJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxgTBQAKCRB33NvayMhJ0aeRD/
 91PV5UnxIiCIUjuHU0XK0Rn5Y1zwocAGlTEoB6wlHfei9pbllLZu2gU+IScvrmS0HLbGTDwhhs8pmY
 cGSb+NCUJMoVWwwc2pau1XfdBr7g+JBWxKYVW1qmw17ikvGz4qa4Gp1QVQZvX6jGRvxnRnf9LFp5Li
 aRj7SYco2iefkTlwmSZ37np41Lj89wDl7aZw1vBX0QJWqt0Rf67AjfPOg8r9bsnw2k4tIrmMHHW0R3
 9BStMJeIZM9oOO6mjKXZil5cFfTSBlF776pxwZVLSxJQ+oq9ERKDjQLvpyNnocvGuWSfDdAqX0OO1b
 mKftJ7XtqEbKQTEKY+hlhw+k1pmqeCdORYuLS38Lrx7EDxqT5FF3hW+b87mnvkVTky+a2Jnl+6jRtL
 jUxyoCJzTJP/5qKukRx2x0BSd2x0gmjutvNVnV9NdNrXXTZxnBMgW3H3+sPUXfFeyXDFbDlrmILVbt
 davQ+SM5qrBfiojGO/2x9T+LBK1ma3EM/uqnRBdHvk4MIs5pkIY3nrhssscs46oznoVkdh20z5pms6
 0/vdz9I0Xamwn6tq8yuLiJhdUQ8xKhYlIYXn0zq+58/1vcJ/gMTitRBKLqoffo+TtEASzu9C9rHkcD
 4sokgAibWocAKDZB+xH39rXeevzxIzbT7ulBvI6YopFBth0fYqromXn+nU5g==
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
      dt-bindings: pinctrl: qcom,sm8650-lpass-lpi-pinctrl: document clocks and power domaines when ADSP is not used
      pinctrl: qcom: lpass-lpi: attach all the power domains

 .../pinctrl/qcom,sm8650-lpass-lpi-pinctrl.yaml     | 42 +++++++++++++++++++++-
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           |  9 +++++
 2 files changed, 50 insertions(+), 1 deletion(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20261113-topic-sm8650-el2-pinctrl-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

