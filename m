Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115050;
	b=FrlPuo9IrzQ2fdSmHO7zu74djjLVAlKdNW9y4fEHXjeznpjoW+vDfGM+jcZIaj8h2CwJ
	 6DeyGzzu6Z6397Azcv4uZveRXmD/t25OkE//NgbYd0fsE6UhaS9wBSDeF0IGgcHgA9JRt
	 GBmoTgMbqeu3tmIAyjSFRxdWHAnrx48eWyJJy/ByZRBU3Mr61OoYHlf8woZ/88zmVO/Tb
	 YJHuIcXrzFyrjUPC2UG2xPYmPTye0ih0YDepTvnP6of5vgnz7amoq4MRR6AowEj8JUAlb
	 +arCIPX8BXjDobA7JTzfBLQCpb7MeyH+4CVXldjJYgy0VjWW9SZpx0AxNh/TnojwcQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=EQQVIsXoZjdMoppybxKWlpdQdK4p3rUkQZgljsGM/Zw=;
	b=SWbUT5d9lXGPeFJ0xrdoyu1RawULaSmhGr1jvYiQaFEXYFd/Zq/e43c3I52QywA5g7eM
	 Fq5zIBGRp0v4nGBoeS6oTTYpymazpioQxI77bvtLCkr1gCS4GlHP9ZFViFf5wicMZ5mpT
	 mF8DYs6E6XWJcahdOzGWiUWknBOuKyHDV9uogHp8vXJwoGnxW3SCOo8XMGeXK4vdgQR12
	 ZSepEokwSC6q07g35dUXGqMibSqHxMgEXcLqHoWsSikhv+p/ch8ndjj4xpHePimEFvWDi
	 w+zBNrFpcdB0+FEOHzyPXd/RXWM3aqm8C2F8uxVj+efX2Pqd2gSjFQhO6ms0y0WbTHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGZMxHAc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB42606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 08:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB42606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGZMxHAc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb606491faso59521675e9.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 00:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796115048; x=1796719848; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EQQVIsXoZjdMoppybxKWlpdQdK4p3rUkQZgljsGM/Zw=;
        b=JGZMxHAckJDgAEPDeLDAUYzr/eJhJP47ZO4o8dBxXscWByX7OneJFbYjBlNNP1ns2O
         Ylq7ONdWfnbIMY4pJ+9H+0EzW86wWNILsW0phr6zd3v2BrI1KIOEGlZSdwQzwErkcPNA
         kNm165q8W45RBpX0+iPz2z/SooSm1kPxL9rWxkb8i80ts8ExAaIoyMcXvxzHSH08IJSa
         MBJLJC85QpcT//NHdpipajmjAmqWjoVqBsUCf5IxGru92B+A6ntITKT2PEMHd5ySoZ5J
         8dQXQBsSa6slX+uglGiVlbmuSV+ZsEmjXesPCd+ryNz/2izzXMC9BqnQp2BKQV/2y4JU
         4WFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115048; x=1796719848;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EQQVIsXoZjdMoppybxKWlpdQdK4p3rUkQZgljsGM/Zw=;
        b=mJ7bLhcoLSBN1vlObVO1qT0Im1hgRcEAGv/u45Z3pHtu80jB5DlgQaMGnQLh1gJHZw
         mVrJDCUeOOnkv4L2DEpDngwf8BuycAJIvNACAIOLqXRWYbPsVEkeJ7QHv60Fj3pWZUmy
         8SiB7XxjijI8Rw8ge0ogFRReSivvkHd2WgnlWSXKs1sdZycmBT0rd1K75uT5kupDsFxc
         5YbCruwyAF167udwwIBiN1oZn8uLuWD7OCEvLYRXHH6sA5LxP/LLYuixskgx6eVDSFdo
         vMugf44FC1O82XiO1bnbSOvJylmKnh+ZhPlvsLOzUWfUXXKLamDrg3j0Th6NK7U9eSxN
         uBdw==
X-Gm-Message-State: APuU4Z8rW60X8xifpA6brE/8OlYTcpiJ6KEVkK2YapvEsBTIUt663URt
	Hqgisc499O6y1g58KAgUhPQXYWzcQSquSZL/4il5eDuOkpoFP94qsEEMIhEMUkXcPhY=
X-Gm-Gg: AZFdTZeJYJWon5Lf0m/3Xc37FKEwqIOYkN83Hq6+3PpQO7m9y8Ttkv6yYsj4p7qz6Bw
	ynKu6I+/LqzP//glrFLZ/IiaGeUcn4GFkD3izNpIcGG9Joj/t4UMO/k8ZwQeywH33gCBEQve88C
	J3B0GwZ/z3tl5j3BpXG8pgIGpEIWkPQO74ANOzClmnZDVQDZcc8r++Php83epNICXlQ+ZhBvpMM
	m/PytML6XWouGxN4fpOUbd9rIVL52N5kN2JDbdVhsLi6Wozz4RwKVkeMrwtInmu7j6DQccqoYAB
	qiRzezmZrcEMSwusstrnin/Nf1+OhT6x7uLbAO8L109S1fQoOQnOSOQ4VCuv4jneYhGik6oja8a
	TCOTpV/88jsXPYJmizuGuYVB7YJEAT/IqpafpuYf+q/PLsiJ+8HQPftZT+UZi4hYKjqCfJMV6oD
	Pm+/D4MncFUCefOEjRfA7egs8s7Jm3/fXc5VX+oNKsSTCLhfgTZ+BmsS25ZsXnFDAb1t5vFZLxB
	Z7kqTUkMy6pQXyHyBV8zSnVd6nUk0PMFu7aLB7huTyi1CtkfYuX7VbapmsPFZGByXadItnZmVXW
	u4cJsQQD1xPrDmSYn8BcUxmLICtEhLhg2theUIXS2jQqrpYEKro=
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr727481195e9.14.1796115048485;
        Tue, 01 Dec 2026 00:50:48 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm2139663f8f.32.2026.12.01.00.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:50:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 0/3] usb: typec: qcom-pmic-typec: properly tear down
 port on remove and shutdown
Date: Tue, 01 Dec 2026 09:50:44 +0100
Message-Id: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAGSKDmsC/4WNQQ7CIBREr9Kw9hvAgMGV9zAuKP20GFsqINE0v
 bu0bnRhXL7MzJuJRAwOIzlUEwmYXXR+KLDbVMR0emgRXFOYcMolY5xC8qMzkMzYw834Hqx7YAS
 jDDKUwog9JWU7BlyDMj2d3xzv9QVNWmRLo3Mx+fBcjzNbev8+MgMKSjPBraLS1vp4dYMOfutDS
 5aTzD814peGF4202KDSUllpvzTzPL8AwchvCBQBAAA=
X-Change-ID: 20261120-topic-tcpm-qcom-fixes-c9ce1e65c570
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1999;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Sk5swZYm9y4vWIb5ZylUgy8J+xD/snQrY4oECpH/rs4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDopmXPDNsU1xkYICHAAifZdOzJXwHL+978/pkqAI
 vpq7dLKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw6KZgAKCRB33NvayMhJ0ThlD/
 0X2NvtR0LiRoNj6Q2vu2pqPzKM+U6E9jc8mopfFXAJJ5bj1TMTtGSaNGbHF6YwRYY/exWjX5z1t5/1
 MEyamaom6fCg75Bxujth6iPpsYmqJHpTbQTIuoI7VQNHVIL18xJFCBOPoPzwEUEAWqRcX64UqUB+Ge
 FH52uzkJO3KbNsAs90xObFdOVyZ7DQNdMI+AkWHhdY+gGFRGdPkc9UcGjW02WIRqthYahYCB8gphgM
 v5tU0u+rjPOeqtNiODWOUe4fVXK+HGD7OZxY6rVtbRjtmuKBcyui+dt1tpcMmRX1/S6ew8WIPOZo5v
 Cx1FpX3lTR6h+D2mTeqdv2R/GSMQIC0jZyyygDGt6pu1fhF7S+PilST7pzi7NPjp4a4LLgAlPZegJJ
 csxj8rUP9ITc4xVC4wtZXVPSi5HPJegkxWQv/VJNAucjXNfwrPNHpgyll9Y/tguD5LgVPJWoaGQy/l
 WIvUJeTMWD0NtcFPy4fpmo/co/nntJW45U/YRjYyJkxKG6/o09zeE+Iq4O4OEJjXhlUSFNJPhUzIcK
 9cxe0i7HqSz8sQNSl2bhmhajiL/ZF88Bw5M64AMeffl6Mtld/FQ9f+vdxjm12uslPyyljx4Dhiayj+
 Q06G/qu31nE86l+8hs1jWGzZE7xDLGOThT3s/PNFbnJsaYX9zoHcVsrb7PUg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The current driver doesn't leave the port in the same
state as found when probing, and leaves the port enabled
on system shutdown.

Loosely depends on [1].

[1] https://lore.kernel.org/all/20261125-topic-tcpm-core-fixes-v2-0-aede2a3471f4@linaro.org/

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v3:
- Squash patch 3 in patch 2
- Move patch 4 as patch 2 and move patch 2 as last patch
- Call qcom_pmic_typec_port_disable() from qcom_pmic_typec_port_probe() with the proper teardown sequencer
- Link to v2: https://patch.msgid.link/20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org

Changes in v2:
- Add Fixes and review tags
- Also disable on remove
- New patch: switch to SNK_ONLY before DISABLE when disabling port
- New patch: detach the port on probe
- Link to v1: https://patch.msgid.link/20261120-topic-tcpm-qcom-fixes-v1-0-9a152f906fba@linaro.org

To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Guenter Roeck <linux@roeck-us.net>
To: Casey Connolly <casey.connolly@linaro.org>
To: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-usb@vger.kernel.org

---
Neil Armstrong (3):
      usb: typec: qcom-pmic-typec: pdphy: disable the PD PHY on stop
      usb: typec: qcom-pmic-typec: detach the port on probe
      usb: typec: qcom-pmic-typec: detach the port on shutdown

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 12 +++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  1 +
 .../usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c    |  2 +-
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 30 ++++++++++++++++++++++
 4 files changed, 44 insertions(+), 1 deletion(-)
---
base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
change-id: 20261120-topic-tcpm-qcom-fixes-c9ce1e65c570

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

